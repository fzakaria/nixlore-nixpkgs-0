From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: librewolf: about:editprofile is blank
Date: Mon, 24 Aug 2026 11:36:25 +0000
Message-ID: <556041.c5394638035@nixpkgs.nixlore.dev>
In-Reply-To: <556041@nixpkgs.nixlore.dev>
References: <556041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/556041#issuecomment-5394638035
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to be an upstream Firefox bug? The main Firefox package is affected too, so this isn't LibreWolf specific. A workaround I found is to go into `about:profilemanager` and create a new profile. After that you can edit both the newly created and the main profile without any issues through `about:editprofile`.You can also delete the new profile afterwards.

https://github.com/user-attachments/assets/adf5de00-b89c-4af8-be41-0a69454d8565
