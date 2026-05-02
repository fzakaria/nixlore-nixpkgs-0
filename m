From: "korken89" <korken89@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kicad: compress step uses zip instead of zstd for stpZ compression
Date: Sat, 02 May 2026 08:21:18 +0000
Message-ID: <512090.c4363396479@nixpkgs.nixlore.dev>
In-Reply-To: <512090@nixpkgs.nixlore.dev>
References: <512090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/512090#issuecomment-4363396479
X-GitHub-Login: korken89
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is a bug in KiCAD, the recommendation is clear on that ZIP is the compression algorithm to use. Have you checked if it's reported as bug in KiCAD or if it's a side-step by design?

For reference, section 3.1: https://www.mbx-if.org/home/wp-content/uploads/2024/05/rec_prac_file_compression_v12.pdf
