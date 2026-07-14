From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: blender: crashes when using GPU rendering with HIP
Date: Tue, 14 Jul 2026 15:16:34 +0000
Message-ID: <530702.c4970830241@nixpkgs.nixlore.dev>
In-Reply-To: <530702@nixpkgs.nixlore.dev>
References: <530702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/530702#issuecomment-4970830241
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to resolve the libllvm conflicts but failed. For now above PR will disable OSL when building with rocmSupport, which resolves the issue. See also [related upstream issue](https://projects.blender.org/blender/blender/issues/123843).
