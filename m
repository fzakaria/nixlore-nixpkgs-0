From: "GabrielDougherty" <GabrielDougherty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zmx: 0.8.0 -> 0.8.1
Date: Sat, 12 Sep 2026 13:42:19 +0000
Message-ID: <562584.r5186568208@nixpkgs.nixlore.dev>
In-Reply-To: <562584@nixpkgs.nixlore.dev>
References: <562584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562584#pullrequestreview-5186568208
X-GitHub-Login: GabrielDougherty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

[nix-shell:~/.cache/nixpkgs-review/pr-562584]$ zmx run smoke -d sh -c 'echo hello-from-zmx'
zmx wait smoke
zmx history smoke | tail -5
zmx kill smoke
session "smoke" created
command sent!
[1789220444] waiting task=smoke
[1789220444] completed task=smoke exit_code=0                                                                                                                                         task(s) completed!                                                                                                                                                                    sh -c 'echo hello-from-zmx'; echo ZMX_TASK_COMPLETED:d0f7:$?
Gabriels-MacBook-Pro:pr-562584 gabriel$ sh -c 'echo hello-from-zmx'; echo ZMX_TASK_COMPLETED:d0f7:$?
hello-from-zmx
ZMX_TASK_COMPLETED:d0f7:0
Gabriels-MacBook-Pro:pr-562584 gabriel$killed session smoke

[nix-shell:~/.cache/nixpkgs-review/pr-562584]$

Reviewed-by: GabrielDougherty <GabrielDougherty@users.noreply.github.com>
