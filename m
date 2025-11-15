From: "nekowinston" <nekowinston@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] gnomeExtensions: GIRepository fixes
Date: Sat, 15 Nov 2025 17:14:28 +0000
Message-ID: <461784.c3536688264@nixpkgs.nixlore.dev>
In-Reply-To: <461784@nixpkgs.nixlore.dev>
References: <461784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461784#issuecomment-3536688264
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks for taking care of this! How did you figure out this is needed? The extensions didn't work without `dup_default()`?

I ran into errors like this: https://github.com/user-attachments/assets/2a29556d-da9d-42df-b69d-6564531fb238
and https://gjs-docs.gnome.org/girepository30~3.0/girepository.repository#function-dup_default mentions that it's new for 2.86

Regarding the explicit version, one extension gave me trouble without it being specified, but I haven't noted down which one, I'll see if its needed for the others. Sorry, pretty bad with multitasking a bunch of similar changes :sweat_smile:
