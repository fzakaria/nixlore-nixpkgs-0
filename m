From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thunderbird-bin: support darwin platforms
Date: Sat, 18 Oct 2025 12:47:14 +0000
Message-ID: <449760.c3418407733@nixpkgs.nixlore.dev>
In-Reply-To: <449760@nixpkgs.nixlore.dev>
References: <449760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449760#issuecomment-3418407733
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree, based on these lines that clearly break notarizations, at least `firefox-bin` would have the same problem.

https://github.com/NixOS/nixpkgs/blob/cd39f1bc00b74535bbbbad2f69a90ee8e7350999/pkgs/applications/networking/browsers/firefox/wrapper.nix#L454-L456
