From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ipcalc: 1.2.0 -> 1.2.1
Date: Fri, 04 Dec 2026 21:06:16 +0000
Message-ID: <597495.r6196814407@nixpkgs.nixlore.dev>
In-Reply-To: <597495@nixpkgs.nixlore.dev>
References: <597495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597495#pullrequestreview-6196814407
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

```
- Geographic information comes from the DB-IP Lite databases instead of
  the outdated GeoLite2 ones; the databases can be set at build time with
  the maxminddb_location_country, maxminddb_location_city and
  maxminddb_location_asn meson options.

```
