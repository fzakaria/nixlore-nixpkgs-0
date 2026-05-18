From: "Random936" <Random936@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Backport_to_Stable:_nginx_1.28.3_=E2=86=92_1.30.1_following_CVE?= =?utf-8?q?-2026-42945_with_CVSS_score_of_9.2?=
Date: Mon, 18 May 2026 14:04:49 +0000
Message-ID: <521589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/521589
X-GitHub-Login: Random936
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Package name

nginx

### Version in unstable

1.30.1

### Version in stable

1.28.3

### Reasoning for backport

CVE-2026-42945 was released recently for Nginx allowing remote code execution in versions before `1.30.1` and `1.31.0`. This is a heap buffer overflow vulnerability that has been present in Nginx since around 2008 and affects the `ngx_http_rewrite_module` module.

More information about this vulnerability can be found below:
https://cybersecuritynews.com/18-year-old-nginx-rce-vulnerability/




### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this backport does not yet exist in an [open pull request](https://github.com/NixOS/nixpkgs/pulls?q=is%3Apr+in%3Atitle+backport).
- [x] I assert that this is not a [duplicate of any known issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%229.needs%3A+port+to+stable%22+).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/521589
