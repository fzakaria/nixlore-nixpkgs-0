From: "Vortriz" <Vortriz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: julia: packages precompile even after build stage when using `withPackages`
Date: Fri, 03 Oct 2025 06:59:32 +0000
Message-ID: <445298.c3364506183@nixpkgs.nixlore.dev>
In-Reply-To: <445298@nixpkgs.nixlore.dev>
References: <445298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/445298#issuecomment-3364506183
X-GitHub-Login: Vortriz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Works! Even with the polluted `LD_LIBRARY_PATH`, Julia works normally.
