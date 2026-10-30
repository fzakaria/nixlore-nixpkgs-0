From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages.compiler-rt: do not pull in python on Windows
Date: Fri, 30 Oct 2026 15:02:45 +0000
Message-ID: <580968.c6525934912@nixpkgs.nixlore.dev>
In-Reply-To: <580968@nixpkgs.nixlore.dev>
References: <580968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580968#issuecomment-6525934912
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can we use `lib.meta.availableOn stdenv.hostPlatform python3` for this?
