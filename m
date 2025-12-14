From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unreproducible Package: showtime
Date: Sun, 14 Dec 2025 12:34:36 +0000
Message-ID: <469081.c3650888284@nixpkgs.nixlore.dev>
In-Reply-To: <469081@nixpkgs.nixlore.dev>
References: <469081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/469081#issuecomment-3650888284
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

interestingly this package's `__pycache__` is empty except for the file with the incorrect timestamp. Shouldn't the build phase be populating the pycache?
