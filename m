From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xterm: 403 -> 404
Date: Sun, 14 Dec 2025 03:07:48 +0000
Message-ID: <466746.c3650115246@nixpkgs.nixlore.dev>
In-Reply-To: <466746@nixpkgs.nixlore.dev>
References: <466746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466746#issuecomment-3650115246
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am getting errors trying to build this:

```
structuredAttrs is enabled

trying ftp://ftp.invisible-island.net/xterm/xterm-404.tgz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0   0     0   0     0     0     0  --:--:-- --:--:-- --:--:--     0
curl: (67) Access denied: 550
Warning: Problem (retrying all errors). Will retry in 1 second. 3 retries left.
  0     0   0     0   0     0     0     0  --:--:-- --:--:-- --:--:--     0
curl: (67) Access denied: 550
Warning: Problem (retrying all errors). Will retry in 2 seconds. 2 retries 
Warning: left.
  0     0   0     0   0     0     0     0  --:--:-- --:--:-- --:--:--     0
curl: (67) Access denied: 550
Warning: Problem (retrying all errors). Will retry in 4 seconds. 1 retry left.
  0     0   0     0   0     0     0     0  --:--:-- --:--:-- --:--:--     0
curl: (67) Access denied: 550
error: cannot download xterm-404.tgz from any mirror
```

[the invisible-island homepage](https://invisible-island.net/) claims that ftp service was ended in 2023. Will submit a PR pointing to the http archives.
