From: "yuyuyureka" <yuyuyureka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox: crashes in libgallium on aarch64-linux
Date: Wed, 03 Dec 2025 15:28:01 +0000
Message-ID: <466417.c3607409687@nixpkgs.nixlore.dev>
In-Reply-To: <466417@nixpkgs.nixlore.dev>
References: <466417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/466417#issuecomment-3607409687
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are a total of [226 reported crashes](https://crash-stats.mozilla.org/signature/?platform_pretty_version=~NixOS&signature=libgallium-25.3.0.so&date=%3E%3D2025-11-26T15%3A16%3A00.000Z&date=%3C2025-12-03T15%3A16%3A00.000Z&_columns=date&_columns=product&_columns=version&_columns=build_id&_columns=platform&_columns=reason&_columns=address&_columns=install_time&_columns=startup_crash&_sort=-date&page=1#summary) _on amd64_ (Intel graphics) systems with NixOS+mesa 25.3.0, while there was [only 1](https://crash-stats.mozilla.org/signature/?platform_pretty_version=~NixOS&signature=libgallium-25.2.6.so&date=%3E%3D2025-11-26T15%3A16%3A00.000Z&date=%3C2025-12-03T15%3A16%3A00.000Z&_columns=date&_columns=product&_columns=version&_columns=build_id&_columns=platform&_columns=reason&_columns=address&_columns=install_time&_columns=startup_crash&_sort=-date&page=1#summary) such crash during the lifetime of mesa 25.2.6. Are you saying Intel graphics is an experimental platform?
