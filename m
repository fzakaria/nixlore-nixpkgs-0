From: "dschrempf" <dschrempf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Emacs nongnu packages: Nonexisting revision
Date: Tue, 06 Jan 2026 19:02:23 +0000
Message-ID: <436534.c3715932268@nixpkgs.nixlore.dev>
In-Reply-To: <436534@nixpkgs.nixlore.dev>
References: <436534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/436534#issuecomment-3715932268
X-GitHub-Login: dschrempf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The workaround doesn't work for me anymore. I am getting the error

```
structuredAttrs is enabled

trying https://cgit.git.savannah.gnu.org/cgit/emacs/nongnu.git/snapshot/nongnu-9ee5a7657a22e836618813c2e2>
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
^M  0     0   0     0   0     0     0     0  --:--:-- --:--:-- --:--:--     0^M  0     0   0     0   0   >
curl: (22) SSL certificate OpenSSL verify result: unable to get local issuer certificate (20)
Warning: Problem (retrying all errors). Will retry in 1 second. 3 retries left.
^M  0     0   0     0   0     0     0     0  --:--:-- --:--:-- --:--:--     0^M  0     0   0     0   0   >
curl: (22) SSL certificate OpenSSL verify result: unable to get local issuer certificate (20)
Warning: Problem (retrying all errors). Will retry in 2 seconds. 2 retries
Warning: left.
^M  0     0   0     0   0     0     0     0  --:--:-- --:--:-- --:--:--     0^M  0     0   0     0   0   >
curl: (22) SSL certificate OpenSSL verify result: unable to get local issuer certificate (20)
Warning: Problem (retrying all errors). Will retry in 4 seconds. 1 retry left.
^M  0     0   0     0   0     0     0     0  --:--:-- --:--:-- --:--:--     0^M  0     0   0     0   0   >
curl: (22) SSL certificate OpenSSL verify result: unable to get local issuer certificate (20)
error: cannot download source from any mirror
```
