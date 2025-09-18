From: "Kupac" <Kupac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rstudio: 2025.05.1+513 -> 2025.09.0+387
Date: Thu, 18 Sep 2025 08:30:05 +0000
Message-ID: <443875.r3238170064@nixpkgs.nixlore.dev>
In-Reply-To: <443875@nixpkgs.nixlore.dev>
References: <443875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443875#pullrequestreview-3238170064
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks for making quick work of this :) Both rstudioWrapper and rstudioServerWrapper are functional on x86_64-linux. The [only issue](https://github.com/NixOS/nixpkgs/issues/442285) remains the wrong working directory, but this can be addressed in a separate PR. Also, it only affects rstudio, and not rstudio-server (that one starts in the home dir of the user).

Reviewed-by: Kupac <Kupac@users.noreply.github.com>
