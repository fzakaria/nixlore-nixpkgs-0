From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-asssistant: Add extraConfig option to add arbitrary string to configuration.yaml
Date: Sat, 27 Sep 2025 14:08:56 +0000
Message-ID: <446513.c3341772870@nixpkgs.nixlore.dev>
In-Reply-To: <446513@nixpkgs.nixlore.dev>
References: <446513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446513#issuecomment-3341772870
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The config is already a freeform type, so the only added feature here is to allow for stringy config, and I'm not convinced we'd want that.
