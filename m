From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] veloren: fix wayland support
Date: Fri, 26 Sep 2025 21:03:43 +0000
Message-ID: <446250.r3273953221@nixpkgs.nixlore.dev>
In-Reply-To: <446250@nixpkgs.nixlore.dev>
References: <446250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446250#pullrequestreview-3273953221
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks all good:

- tested with `ldd` that there are no missing shared objects
- tested wayland by running it under weston
- closure size increased by ~1MB

Reviewed-by: rnhmjoj <rnhmjoj@users.noreply.github.com>
