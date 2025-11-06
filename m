From: "thanegill" <thanegill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] esphome: fix compilation for esp-idf framework devices
Date: Thu, 06 Nov 2025 00:57:39 +0000
Message-ID: <451760.c3494314122@nixpkgs.nixlore.dev>
In-Reply-To: <451760@nixpkgs.nixlore.dev>
References: <451760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451760#issuecomment-3494314122
X-GitHub-Login: thanegill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can I provide any help with this? I am happy to get my hands dirty to have Esphome working again :)

You sure can! I'd like to get a nixosTest that covers what esphome does in [this integration test](https://github.com/esphome/esphome/blob/dev/script/test), but in the same systemd environment that the esphome-dashboard is run in. There's seems to be some esphome device compile errors that are specific to running in the systemd environment, such as #339557.
