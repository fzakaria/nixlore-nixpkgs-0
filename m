From: "provokateurin" <provokateurin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nextcloud32: init at 32.0.0
Date: Tue, 07 Oct 2025 09:04:11 +0000
Message-ID: <446632.c3375894955@nixpkgs.nixlore.dev>
In-Reply-To: <446632@nixpkgs.nixlore.dev>
References: <446632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446632#issuecomment-3375894955
X-GitHub-Login: provokateurin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The only option is to disable the app, otherwise it will always trigger https://github.com/nextcloud/app_api/blob/main/lib/SetupChecks/DaemonCheck.php.
We could patch that (core/shipped.json) and not have the app enabled by default.
