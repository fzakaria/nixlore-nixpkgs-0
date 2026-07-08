From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tellico: 4.2 -> 4.2.1
Date: Wed, 08 Jul 2026 14:58:50 +0000
Message-ID: <538281.c4916146587@nixpkgs.nixlore.dev>
In-Reply-To: <538281@nixpkgs.nixlore.dev>
References: <538281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538281#issuecomment-4916146587
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I should have run another review or run locally but the error is due to unable to get source (which, I think, is temporary):

```
         > trying https://invent.kde.org/api/v4/projects/office%2Ftellico/repository/archive.tar.gz?sha=refs%2Ftags%2Fv4.2.1
         >   % Total    % Received % Xferd  Average Speed  Time    Time    Time   Current
         >                                  Dload  Upload  Total   Spent   Left   Speed
         >   0      0   0      0   0      0      0      0                              0
         > curl: (22) The requested URL returned error: 502
         > Warning: Problem : HTTP error. Retrying in 1 second. 3 retries left.
         >   0      0   0      0   0      0      0      0                              0
         > curl: (22) The requested URL returned error: 502
         > Warning: Problem : HTTP error. Retrying in 2 seconds. 2 retries left.
         >   0      0   0      0   0      0      0      0                              0
         > curl: (22) The requested URL returned error: 502
         > Warning: Problem : HTTP error. Retrying in 4 seconds. 1 retry left.
         >   0      0   0      0   0      0      0      0                              0
         > curl: (22) The requested URL returned error: 502
         > error: cannot download source from any mirror
         For full logs, run:
```
