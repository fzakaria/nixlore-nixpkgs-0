From: "appsforartists" <appsforartists@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] balatro: add support for Google Play and Xbox PC editions
Date: Sat, 07 Feb 2026 06:51:57 +0000
Message-ID: <487860.c3863752876@nixpkgs.nixlore.dev>
In-Reply-To: <487860@nixpkgs.nixlore.dev>
References: <487860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487860#issuecomment-3863752876
X-GitHub-Login: appsforartists
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I should also add that this includes touch support, but you have to add **"Action Sets > Always On Command > Touchscreen Native Support"** to your Steam Input controller settings.

The VDF representation is
```vdf
                        "always_on_action"
                        {
                                "activators"
                                {
                                        "full_press"
                                        {
                                                "bindings"
                                                {
                                                        "binding"               "controller_action ts_n"
                                                }
                                        }
                                }
                                "disabled_activators"
                                {
                                }
                        }
```

but I don't know that there's anywhere you can put that snippet to help Steam find it and attach it to Balatro.
