From: "typedrat" <typedrat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/prometheus: init qBittorrent exporter
Date: Mon, 03 Nov 2025 19:36:10 +0000
Message-ID: <456684.c3482182544@nixpkgs.nixlore.dev>
In-Reply-To: <456684@nixpkgs.nixlore.dev>
References: <456684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456684#issuecomment-3482182544
X-GitHub-Login: typedrat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The minimal set to be able to handle what I use currently is:

- `ENABLE_HIGH_CARDINALITY`
- `ENABLE_INCREASED_CARDINALITY`
- `ENABLE_LABEL_WITH_HASH`
- `ENABLE_LABEL_WITH_TRACKER`
- `ENABLE_TRACKER`
- `EXPORTER_PORT`
- `EXPORTER_URL`
- `QBITTORRENT_BASE_URL`
- `QBITTORRENT_PASSWORD_FILE`
- `QBITTORRENT_TIMEOUT`
- `QBITTORRENT_USERNAME`
