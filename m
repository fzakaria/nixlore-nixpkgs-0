From: "no-ej" <no-ej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: yt-dlp needs PO Token Provider
Date: Thu, 08 Jan 2026 23:59:26 +0000
Message-ID: <477344.c3726429338@nixpkgs.nixlore.dev>
In-Reply-To: <477344@nixpkgs.nixlore.dev>
References: <477344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/477344#issuecomment-3726429338
X-GitHub-Login: no-ej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 It is not affiliated, but [recommended](https://github.com/yt-dlp/yt-dlp/wiki/PO-Token-Guide#po-token-provider-plugins) by yt-dlp, since it's already packaged for NixOS, you could add it to yt-dlp's default.nix and leave it as opt-in, so users can individually choose to use it or not. It's not like it's going to break anything.
