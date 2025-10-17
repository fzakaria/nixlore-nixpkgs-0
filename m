From: "yechielw" <yechielw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pinchflat: make TZ variable optional
Date: Fri, 17 Oct 2025 14:55:33 +0000
Message-ID: <452647.c3415930992@nixpkgs.nixlore.dev>
In-Reply-To: <452647@nixpkgs.nixlore.dev>
References: <452647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452647#issuecomment-3415930992
X-GitHub-Login: yechielw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @charludo.
Just to be clear, I opned this PR becaus i was failing to build nixos whcich was caused by me enabling automatic-timezoned which sets `time.timeZone` to `null` and i was unaware of https://github.com/NixOS/nixpkgs/pull/443248
