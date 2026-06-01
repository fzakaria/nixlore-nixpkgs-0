From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beeper: harden postExtract for app.asar layout
Date: Mon, 01 Jun 2026 21:24:28 +0000
Message-ID: <525470.c4596634254@nixpkgs.nixlore.dev>
In-Reply-To: <525470@nixpkgs.nixlore.dev>
References: <525470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525470#issuecomment-4596634254
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This keeps the packaged version unchanged and makes the existing updater patching work with both layouts. When `app.asar` is present, it is extracted, patched, and repacked. The old unpacked layout still works.

This is overengineering, we only need to update postExtract together with the next update. 

Also the commit message does not explain the rest of the changes.
