From: "mirkolenz" <mirkolenz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] claude-code-bin: init at 2.0.1
Date: Tue, 30 Sep 2025 11:24:03 +0000
Message-ID: <447265.c3351516875@nixpkgs.nixlore.dev>
In-Reply-To: <447265@nixpkgs.nixlore.dev>
References: <447265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447265#issuecomment-3351516875
X-GitHub-Login: mirkolenz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As far as I can tell from some experiments, the version flag is effectively ignored by nix-update when run with the use-update-script flag. I modified the update.sh to reflect that and extracted the native package to `claude-code-bin`. Let me know if anyone else wants to serve as a maintainer here. While I was at it, also added a new argument `manifestFile` to the callPackage inputs to make overriding easier (I have my own update script that runs daily, removing the need for me to wait for changes to be propagated to nixpkgs channels). Let me know if any changes should be made 😄
