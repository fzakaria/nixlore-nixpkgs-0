From: "TheArcaneBrony" <TheArcaneBrony@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains.{clion,datagrip,goland,jetbrains-{gateway,mps},rider,ruby-mine,rust-rover,webstorm}: -> latest
Date: Wed, 18 Nov 2026 04:52:40 +0000
Message-ID: <589747.c6969433922@nixpkgs.nixlore.dev>
In-Reply-To: <589747@nixpkgs.nixlore.dev>
References: <589747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589747#issuecomment-6969433922
X-GitHub-Login: TheArcaneBrony
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hm, problem, seems both clion and rider have added dependencies on wekbit2gtk-4.0.so.37 (webkitgtk_4_0, removed) and libsoup_2_4.so.1 (libsoup_2_4, removed, vulnerable)
unsure how i should handle this? will mark the PR as draft for the time being, was really hoping to get rider updated to get .NET 11 support...
