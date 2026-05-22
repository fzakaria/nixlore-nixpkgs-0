From: "azban" <azban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pihole-ftl: fix setup script to add allow and block lists
Date: Fri, 22 May 2026 23:45:52 +0000
Message-ID: <501100.c4523388802@nixpkgs.nixlore.dev>
In-Reply-To: <501100@nixpkgs.nixlore.dev>
References: <501100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501100#issuecomment-4523388802
X-GitHub-Login: azban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000

> I now get this error, anyone has an idea how to fix that?

I'm not sure how you got into that state, but it seems like unless you've done something to update gravity manually, I think it would be worth trying to delete your gravity db file and restart `pihole-ftl-setup.service`. It doesn't look like there is anything stateful in the database, and it should be regenerated with the restart of the setup service.

https://github.com/user-attachments/assets/47243a60-d51b-46f6-a1da-dcad2a356a13
