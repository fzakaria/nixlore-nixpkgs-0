From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] homebridge-config-ui-x: fix meta.mainProgram
Date: Thu, 30 Oct 2025 14:50:28 +0000
Message-ID: <457005.c3468417589@nixpkgs.nixlore.dev>
In-Reply-To: <457005@nixpkgs.nixlore.dev>
References: <457005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457005#issuecomment-3468417589
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

CI failure appears a temporal one

---

```
  response: {
    url: 'https://api.github.com/repos/NixOS/nixpkgs/compare/release-25.05...7bd427114b168750ac310318136d28eea66e1d83?per_page=1&page=2',
    status: 422,
    headers: {
      'access-control-allow-origin': '*',
Error: Unhandled error: HttpError: Server Error: Sorry, this diff is taking too long to generate.: {"resource":"Comparison","field":"diff","code":"not_available"}
      'access-control-expose-headers': 'ETag, Link, Location, Retry-After, X-GitHub-OTP, X-RateLimit-Limit, X-RateLimit-Remaining, X-RateLimit-Used, X-RateLimit-Resource, X-RateLimit-Reset, X-OAuth-Scopes, X-Accepted-OAuth-Scopes, X-Poll-Interval, X-GitHub-Media-Type, X-GitHub-SSO, X-GitHub-Request-Id, Deprecation, Sunset',
      'content-length': '253',
```

=> fixed by rebase and force push
