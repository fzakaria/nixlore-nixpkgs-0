From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: OpenImageIO: Signed integer overflow in ConvertCbYCrYToRGB leads to heap out-of-bounds write in DPX 4:2:2 decoder
Date: Tue, 19 May 2026 15:02:59 +0000
Message-ID: <520486.c4489097351@nixpkgs.nixlore.dev>
In-Reply-To: <520486@nixpkgs.nixlore.dev>
References: <520486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/520486#issuecomment-4489097351
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@LeSuisse Thank you! I have backport the openimageio 3.1.13.1 to stable (#521871)
