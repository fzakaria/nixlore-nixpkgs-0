From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocmPackages.hipblaslt.src: compress yaml in postFetch to meet output limit
Date: Sat, 07 Mar 2026 16:12:32 +0000
Message-ID: <497589.c4016820108@nixpkgs.nixlore.dev>
In-Reply-To: <497589@nixpkgs.nixlore.dev>
References: <497589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497589#issuecomment-4016820108
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still smoke testing, will merge upon completion.

`pkgsRocm.firefox` depends on it via `onnxruntime`. If you don't care about firefox ML stuff, turning off the global `rocmSupport` option and accessing eg `pkgsRocm.blender`, `pkgsRocm.llama-cpp` specifically may work better for you.
