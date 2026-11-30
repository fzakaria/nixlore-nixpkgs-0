From: "hhei48" <hhei48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linux: bluetooth unusable
Date: Mon, 30 Nov 2026 13:43:35 +0000
Message-ID: <584582.c7280263310@nixpkgs.nixlore.dev>
In-Reply-To: <584582@nixpkgs.nixlore.dev>
References: <584582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/584582#issuecomment-7280263310
X-GitHub-Login: hhei48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On the logs you sent, there is `hci0` and `hci1`. Do you perhaps have 2 bluetooth chip and they are conflicting with each other? Both controller has been timed out as well: `command XXXXXX tx timeout`.
