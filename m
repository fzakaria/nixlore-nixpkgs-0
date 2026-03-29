From: "azban" <azban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Remove aes_generic usage
Date: Sun, 29 Mar 2026 21:35:09 +0000
Message-ID: <504812.c4151136784@nixpkgs.nixlore.dev>
In-Reply-To: <504812@nixpkgs.nixlore.dev>
References: <504812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504812#issuecomment-4151136784
X-GitHub-Login: azban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, I just read your bit about the alias. That is good to know. Regardless, if someone is specifying that manually, it will break when updating to 7.0. This allows for a deprecation warning for users to make these changes without breaking installations.
