From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/scx-loader: init scx-loader at 1.0.16
Date: Mon, 22 Sep 2025 14:33:20 +0000
Message-ID: <445224.r3253200267@nixpkgs.nixlore.dev>
In-Reply-To: <445224@nixpkgs.nixlore.dev>
References: <445224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445224#pullrequestreview-3253200267
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for your work on this. But this as you said doesn't support loading C schedulers. Can we send a feature request to upstream about this? CC @JakeHillion 

Keeping both of them would just be confusing to end users. Perhaps it could replace the scx service altogether?

To be honest I deliberately ignored this binary as on NixOS we could do pretty much everything already.
