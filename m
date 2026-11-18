From: "theCapypara" <theCapypara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains.{clion,datagrip,goland,jetbrains-{gateway,mps},rider,ruby-mine,rust-rover,webstorm}: -> latest
Date: Wed, 18 Nov 2026 05:29:38 +0000
Message-ID: <589747.c6970018598@nixpkgs.nixlore.dev>
In-Reply-To: <589747@nixpkgs.nixlore.dev>
References: <589747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589747#issuecomment-6970018598
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> hm, problem, seems both clion and rider have added dependencies on wekbit2gtk-4.0.so.37 (webkitgtk_4_0, removed) and libsoup_2_4.so.1 (libsoup_2_4, removed, vulnerable)

It would be interesting to know why / for what component they added this dependency and potentially patch it out? It might be worth asking upstream about this.

We also have this issue with how .NET is packaged currently (reported by a Rider dev): #489048
