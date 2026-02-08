From: "jordycoding" <jordycoding@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] leantime: init with module at 3.6.2
Date: Sun, 08 Feb 2026 00:32:16 +0000
Message-ID: <487681.c3865833329@nixpkgs.nixlore.dev>
In-Reply-To: <487681@nixpkgs.nixlore.dev>
References: <487681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487681#issuecomment-3865833329
X-GitHub-Login: jordycoding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do you now if there is a way to bypass the "Navigate to <yourdomain.com>/install" step?

From a quick look in the source code it seems that the application checks if the installation is complete by checking if there are any users in the zp_user table.  From what I can see the entire database is created in this install step, and the user is then inserted. I don't see anything in the docs or any mentions in the code about preseeding a user.
