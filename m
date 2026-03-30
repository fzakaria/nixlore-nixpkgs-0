From: "sjcobb2022" <sjcobb2022@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-facter-modules: NVIDIA driver incorrectly added to initrd modules, causing build failure
Date: Mon, 30 Mar 2026 19:42:12 +0000
Message-ID: <485579.c4157687281@nixpkgs.nixlore.dev>
In-Reply-To: <485579@nixpkgs.nixlore.dev>
References: <485579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/485579#issuecomment-4157687281
X-GitHub-Login: sjcobb2022
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Agreed, this just gets it functioning for bootstrapping

For intel CPUs one should put modset instead of amdgpu
