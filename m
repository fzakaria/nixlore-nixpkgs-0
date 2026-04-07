From: "hey2022" <hey2022@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ankiAddons.anki-contanki: init at 1.0
Date: Tue, 07 Apr 2026 09:54:36 +0000
Message-ID: <507286.c4198127091@nixpkgs.nixlore.dev>
In-Reply-To: <507286@nixpkgs.nixlore.dev>
References: <507286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507286#issuecomment-4198127091
X-GitHub-Login: hey2022
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Right now only add-ons that can support declarative `user_files` (which is most of them) are supported. Mixing in imperative stuff isn't trivial.

A thought is that by slightly modifying the patch we can set `open` to write to disk by redirecting the read and write to a different path. Which I think shouldn't be that hard, but depends if you want to support this.
