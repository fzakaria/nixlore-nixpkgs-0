From: "mio-aotearoa" <mio-aotearoa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tuxguitar: build from source, add darwin support, update to 2.0.1
Date: Fri, 30 Jan 2026 10:15:23 +0000
Message-ID: <458083.rc2745565659@nixpkgs.nixlore.dev>
In-Reply-To: <458083.rc2745259568@nixpkgs.nixlore.dev>
References: <458083@nixpkgs.nixlore.dev> <458083.rc2745259568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458083#discussion_r2745565659
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tu/tuxguitar/package.nix b/pkgs/by-name/tu/tuxguitar/package.nix
> @@ -1,70 +1,237 @@
> [...]
> +      fi
> +    done
> +
> +    # Only install templates that should appear in "Create New" menu (not localized defaults) - workaround for https://github.com/helge17/tuxguitar/issues/961
> +    mkdir -p $out/share/templates
> +    cp $out/lib/tuxguitar/share/templates/template-1.tg $out/share/templates/
> +    cp $out/lib/tuxguitar/share/templates/template-2.tg $out/share/templates/
> +    cp $out/lib/tuxguitar/share/templates/templates.xml $out/share/templates/

❯ nix-locate share/templates
pyspread.out                                          3 d /nix/store/p3yj60v3w1xs4ah8ink4bzgr97wixzqn-pyspread-2.4/lib/python3.13/site-packages/pyspread/share/templates
omnom.out                                            31 d /nix/store/gb03nzgn8ycrinf4z85zslcqca8svas6-omnom-0.7.0/share/templates
nikto.out                                            15 d /nix/store/bxqm0a4da3d57nqdd0mp5vmr5rrx1qbz-nikto-2.5.0/share/templates
icebreaker.out                                        2 d /nix/store/0g642rci0c349w8nr0jxhlyqj714ha78-icebreaker-0-unstable-2023-08-13/share/templates
hockeypuck-web.out                                    2 d /nix/store/xga593sm6l02xhk3aa50d6ps3jbaiawl-hockeypuck-web-2.1.0/share/templates
kdePackages.calligra.out                              5 d /nix/store/sgm6asy7586a97wn07dj69incgp80i78-calligra-25.08.3/share/templates
blockbook.out                                        14 d /nix/store/99pl0l62yn6x0pcdb80a7k0biyrwclh4-blockbook-0.5.0/share/templates
