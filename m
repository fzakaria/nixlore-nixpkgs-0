From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/uwsm: Could not find entry
Date: Mon, 09 Feb 2026 08:48:01 +0000
Message-ID: <485123.c3870221816@nixpkgs.nixlore.dev>
In-Reply-To: <485123@nixpkgs.nixlore.dev>
References: <485123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/485123#issuecomment-3870221816
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding that value to `XDG_DATA_DIRS` does basically nothing. It only exposes the session files, which should not actually matter.
