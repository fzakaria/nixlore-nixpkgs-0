From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3Packages.ultralytics: Environment does not support cv2.imshow() or PIL Image.show()
Date: Thu, 13 Nov 2025 13:06:00 +0000
Message-ID: <461242.c3527736027@nixpkgs.nixlore.dev>
In-Reply-To: <461242@nixpkgs.nixlore.dev>
References: <461242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/461242#issuecomment-3527736027
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think part of the issue is that this is currently only intended to be used as python library? Maybe we can add a binary package for it and wrap with the required dependencies (in case that is the issue here).
