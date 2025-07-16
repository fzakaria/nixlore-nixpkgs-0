From: "IQubic" <IQubic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] archipelago-minecraft: drop
Date: Wed, 16 Jul 2025 16:57:53 +0000
Message-ID: <425672.c3079463004@nixpkgs.nixlore.dev>
In-Reply-To: <425672@nixpkgs.nixlore.dev>
References: <425672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425672#issuecomment-3079463004
X-GitHub-Login: IQubic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Than you for doing this. I would have done it myself, but I was very busy. If there's anything simple I can do to get this ready to be pulled, let me know.

The official change log for Archipelago 0.6.2 lists Minecraft as one of the dropped games. Minecraft was the only game we were special casing due to the JDK17 dependency.
https://github.com/ArchipelagoMW/Archipelago/releases/tag/0.6.2

@pyrox0 Can you see if there's anything else we need to do in Nixpkgs to deal with the other games that are getting dropped from official upstream support? Because I'm not seeing anything else we need to do explicitly, but I might be missing something here.
