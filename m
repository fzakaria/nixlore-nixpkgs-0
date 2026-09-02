From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] epkowa: fix iscan-data download
Date: Wed, 02 Sep 2026 10:23:49 +0000
Message-ID: <558210.r5088429006@nixpkgs.nixlore.dev>
In-Reply-To: <558210@nixpkgs.nixlore.dev>
References: <558210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558210#pullrequestreview-5088429006
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this does not seem to work for me
```

building '/nix/store/cinhb57sjn2xdjlgxnrqhi240jpfp3v7-iscan-data_1.39.2-1.tar.gz.drv'...
structuredAttrs is enabled

trying https://support.epson.net/linux/src/scanner/iscan/iscan-data_1.39.2-1.tar.gz
  % Total    % Received % Xferd  Average Speed  Time    Time    Time   Current
                                 Dload  Upload  Total   Spent   Left   Speed

  0      0   0      0   0      0      0      0                              0
curl: (22) The requested URL returned error: 403
Warning: Problem (retrying all errors). Retrying in 1 second. 3 retries left.

  0      0   0      0   0      0      0      0                              0
curl: (22) The requested URL returned error: 403
Warning: Problem (retrying all errors). Retrying in 2 seconds. 2 retries left.

  0      0   0      0   0      0      0      0                              0
curl: (22) The requested URL returned error: 403
Warning: Problem (retrying all errors). Retrying in 4 seconds. 1 retry left.

  0      0   0      0   0      0      0      0                              0
curl: (22) The requested URL returned error: 403

trying https://web.archive.org/web/http://support.epson.net/linux/src/scanner/iscan/iscan-data_1.39.2-1.tar.gz
  % Total    % Received % Xferd  Average Speed  Time    Time    Time   Current
                                 Dload  Upload  Total   Spent   Left   Speed

  0      0   0      0   0      0      0      0                              0
  0      0   0      0   0      0      0      0           00:01              0
  0      0   0      0   0      0      0      0           00:01              0

  0      0   0      0   0      0      0      0           00:01              0
  0      0   0      0   0      0      0      0           00:02              0
100 102.5k 100 102.5k   0      0  29701      0   00:03   00:03          44899
100 102.5k 100 102.5k   0      0  29700      0   00:03   00:03          44899
100 102.5k 100 102.5k   0      0  29699      0   00:03   00:03          44899
100 102.5k 100 102.5k   0      0  29699      0   00:03   00:03          44899
/nix/store/q77jfnkhvy503h6v8a8v2s13bb656is9-iscan-data_1.39.2-1.tar.gz
```
