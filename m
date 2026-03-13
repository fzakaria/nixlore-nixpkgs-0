From: "c31io" <c31io@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildFHSEnvBubblewrap: missing Wayland socket support
Date: Fri, 13 Mar 2026 04:31:46 +0000
Message-ID: <499139.c4052550913@nixpkgs.nixlore.dev>
In-Reply-To: <499139@nixpkgs.nixlore.dev>
References: <499139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/499139#issuecomment-4052550913
X-GitHub-Login: c31io
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've resolved this issue on the `chatbox` side. As a reference, `insomnia` runs correctly on Wayland when using `appimageTools.wrapType2`, which confirms that `buildFHSEnvBubblewrap` is working as expected.
