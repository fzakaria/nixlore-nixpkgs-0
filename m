From: "lenianiva" <lenianiva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] concourse: init at 7.14.2
Date: Thu, 04 Sep 2025 17:26:17 +0000
Message-ID: <440052.c3254735404@nixpkgs.nixlore.dev>
In-Reply-To: <440052@nixpkgs.nixlore.dev>
References: <440052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440052#issuecomment-3254735404
X-GitHub-Login: lenianiva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is it possible to use `ProtectSystem = "strict"` to sandbox the worker `systemd` service?

We also need to check if we need to bundle `fly-assets` or `resource-types` into the concourse package.
