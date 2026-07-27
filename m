From: "KiyoNetcat" <KiyoNetcat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: vvvvvv
Date: Mon, 27 Jul 2026 13:13:00 +0000
Message-ID: <529759.c5091746057@nixpkgs.nixlore.dev>
In-Reply-To: <529759@nixpkgs.nixlore.dev>
References: <529759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/529759#issuecomment-5091746057
X-GitHub-Login: KiyoNetcat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

seems this may be an issue again, saw this in my build logs a bit ago:
```
error: builder for '/nix/store/l5srahdx615pqrw1s5iw1fy688df9r58-data.zip.drv' failed with exit code 1;
       last 17 log lines:
       > structuredAttrs is enabled
       >
       > trying https://thelettervsixtim.es/makeandplay/data.zip
       >   % Total    % Received % Xferd  Average Speed  Time    Time    Time   Current
       >                                  Dload  Upload  Total   Spent   Left   Speed
       >   0      0   0      0   0      0      0      0                              0
       > curl: (22) The requested URL returned error: 415
       > Warning: Problem (retrying all errors). Retrying in 1 second. 3 retries left.
       >   0      0   0      0   0      0      0      0                              0
       > curl: (22) The requested URL returned error: 415
       > Warning: Problem (retrying all errors). Retrying in 2 seconds. 2 retries left.
       >   0      0   0      0   0      0      0      0                              0
       > curl: (22) The requested URL returned error: 415
       > Warning: Problem (retrying all errors). Retrying in 4 seconds. 1 retry left.
       >   0      0   0      0   0      0      0      0                              0
       > curl: (22) The requested URL returned error: 415
       > error: cannot download data.zip from any mirror
       For full logs, run:
              nix log /nix/store/l5srahdx615pqrw1s5iw1fy688df9r58-data.zip.drv
```

checking the page does show the javascript challenge again
