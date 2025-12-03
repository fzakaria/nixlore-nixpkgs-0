From: "chillcicada" <chillcicada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qq: Can't login after in-application update
Date: Wed, 03 Dec 2025 15:45:58 +0000
Message-ID: <467454.c3607497694@nixpkgs.nixlore.dev>
In-Reply-To: <467454@nixpkgs.nixlore.dev>
References: <467454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/467454#issuecomment-3607497694
X-GitHub-Login: chillcicada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's probably caused by the automatic update. The previous version had a rollback mechanism, while this version does not. You can manually modify the config file at `~/.config/QQ/versions/config.json` to revert via setting the `curVersion` to `3.2.21-42086`.
