From: "undefined-landmark" <undefined-landmark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/prometheus: init qBittorrent exporter
Date: Mon, 03 Nov 2025 10:36:53 +0000
Message-ID: <456684.c3479873235@nixpkgs.nixlore.dev>
In-Reply-To: <456684@nixpkgs.nixlore.dev>
References: <456684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456684#issuecomment-3479873235
X-GitHub-Login: undefined-landmark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That is true, the changes to the configuration options have been pretty minimal. There are also some additional reasons to reduce to amount of options, better described than I could here: https://github.com/NixOS/rfcs/blob/master/rfcs/0042-config-option.md#part-2. 

In the spirit of that RFC I think including every single configuration option is a bit too much. However, I am open to adding a couple of most used once. At the moment we have:
-  `EXPORTER_PORT`
-  `QBITTORRENT_BASE_URL`
-   `QBITTORRENT_USERNAME`
-  `QBITTORRENT_PASSWORD_FILE`

Which ones should we add to that? `EXPORTER_PATH` and `EXPORTER_URL` might be good and stable candidates. But I'd appreciate your input.
