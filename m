From: "zh4ngx" <zh4ngx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beeper: harden postExtract for app.asar layout
Date: Mon, 01 Jun 2026 22:04:49 +0000
Message-ID: <525470.c4596879209@nixpkgs.nixlore.dev>
In-Reply-To: <525470@nixpkgs.nixlore.dev>
References: <525470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525470#issuecomment-4596879209
X-GitHub-Login: zh4ngx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > This keeps the packaged version unchanged and makes the existing updater patching work with both layouts. When `app.asar` is present, it is extracted, patched, and repacked. The old unpacked layout still works.
> 
> This is overengineering, we only need to update postExtract together with the next update.
> 
> Also the commit message does not explain the rest of the changes.

@NickCao thanks for the quick responses and feedback! Simplified on all fronts per your suggestions, working great now.

Let me know how that looks to you now
