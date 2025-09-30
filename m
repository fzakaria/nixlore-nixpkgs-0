From: "Vortriz" <Vortriz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: julia: packages precompile even after build stage when using `withPackages`
Date: Tue, 30 Sep 2025 06:39:27 +0000
Message-ID: <445298.c3350193796@nixpkgs.nixlore.dev>
In-Reply-To: <445298@nixpkgs.nixlore.dev>
References: <445298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/445298#issuecomment-3350193796
X-GitHub-Login: Vortriz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My system by default only has `/run/opengl-driver/lib /run/opengl-driver-32/lib` on `LD_LIBRARY_PATH` (which I put long time back to deal with some graphics issues).

The rest of the stuff must have been added to the local environment when I was experimenting with my Julia project flake. Still, I don't quite understand why it never got removed from that environment when I stripped down the flake to just Julia.
