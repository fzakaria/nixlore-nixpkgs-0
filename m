From: "timhae" <timhae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] stirling-pdf: 2.14.3 -> 3.1.0
Date: Tue, 29 Sep 2026 13:32:51 +0000
Message-ID: <568090.rc4134052850@nixpkgs.nixlore.dev>
In-Reply-To: <568090.patch.383482c29ef1@nixpkgs.nixlore.dev>
References: <568090@nixpkgs.nixlore.dev> <568090.patch.383482c29ef1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568090#discussion_r4134052850
X-GitHub-Login: timhae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stirling-pdf/deps.json b/pkgs/by-name/st/stirling-pdf/deps.json
> @@ -818,71 +1574,51 @@
> [...]
> +   "module": "sha256-1GF9DfcfIC5ymUcYSOYl9PNtf6ZNRsNQP3Cs9IIaRd4=",
> +   "pom": "sha256-5ORCN6ZvQJG8D1sdWiu+IorAFKs8D5GM1vwCujGZkDA="
> +  },
> +  "com/squareup/okio#okio/3.17.0": {
> +   "module": "sha256-PYeNuf/U6VnDD5qDZqiMItAB6bMkN419vu2YVo5+xVk=",
> +   "pom": "sha256-FbSDHoT1ylLdN8HW4XCaKQfi6bwqnD6hPyggMd4MATU="
> +  },
> +  "com/stirling#jpdfium-natives-linux-x64/1.1.5": {

you didn't include the other architectures, notably arm64
