From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] citrix-workspace: 26.04.0.73 -> 26.04.0.105
Date: Tue, 30 Jun 2026 13:50:26 +0000
Message-ID: <534861.r4600927256@nixpkgs.nixlore.dev>
In-Reply-To: <534861@nixpkgs.nixlore.dev>
References: <534861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534861#pullrequestreview-4600927256
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Works like a charm, got some funny logs though. 
```
[nix-shell:~/.cache/nixpkgs-review/pr-534861-2]$ ./results/citrix-workspace-x86_64-linux/bin/selfservice 
Failed to open /etc/systeminfo file
Failed to open /etc/tzagent/info file
Failed to open /setup/terminal.ini

(selfservice:372333): Gtk-CRITICAL **: 15:38:18.664: gtk_widget_get_scale_factor: assertion 'GTK_IS_WIDGET (widget)' failed

(selfservice:372333): Gtk-CRITICAL **: 15:38:18.664: gtk_widget_get_scale_factor: assertion 'GTK_IS_WIDGET (widget)' failed
/run/current-system/sw/bin/xdg-open: line 1032: x-www-browser: command not found
/run/current-system/sw/bin/xdg-open: line 1032: firefox: command not found
/run/current-system/sw/bin/xdg-open: line 1032: iceweasel: command not found
/run/current-system/sw/bin/xdg-open: line 1032: seamonkey: command not found
/run/current-system/sw/bin/xdg-open: line 1032: mozilla: command not found
/run/current-system/sw/bin/xdg-open: line 1032: epiphany: command not found
/run/current-system/sw/bin/xdg-open: line 1032: konqueror: command not found
/run/current-system/sw/bin/xdg-open: line 1032: chromium: command not found
/run/current-system/sw/bin/xdg-open: line 1032: chromium-browser: command not found
/run/current-system/sw/bin/xdg-open: line 1032: google-chrome: command not found
/run/current-system/sw/bin/xdg-open: line 1032: www-browser: command not found
/run/current-system/sw/bin/xdg-open: line 1032: links2: command not found
/run/current-system/sw/bin/xdg-open: line 1032: elinks: command not found
/run/current-system/sw/bin/xdg-open: line 1032: links: command not found
/run/current-system/sw/bin/xdg-open: line 1032: lynx: command not found
/run/current-system/sw/bin/xdg-open: line 1032: w3m: command not found
xdg-open: no method available for opening 'nsgcepa://cloudepaplugin/az-eu-w-device-posture-service.cloud.com/ba969ecf155577680b384ae840f05d40f3c2a6848d8dd295f74e37c4c93ddd1f/qztzfyw8crdc/97f5edfe-8c41-4a0b-8626-4e65db243c7e/'
curl_easy_perform() failed: Couldn't resolve host name
curl_easy_perform() failed: Couldn't resolve host name
```

Reviewed-by: jackrosenberg <jackrosenberg@users.noreply.github.com>
