From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hdf5: 2.2.0-unstable-2026-11-04 -> 2.3.0
Date: Mon, 30 Nov 2026 09:50:59 +0000
Message-ID: <595178.c7274769738@nixpkgs.nixlore.dev>
In-Reply-To: <595178@nixpkgs.nixlore.dev>
References: <595178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595178#issuecomment-7274769738
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Diff LGTM. I trust you have build it...

All HDF5 variants still build. Packages that depend on it seem to be unaffected/no change (as far as it could be tested on staging; e.g. xarray and gdal are broken on staging due to unreleated dependencies).
