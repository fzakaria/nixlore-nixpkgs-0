From: "paperdigits" <paperdigits@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_darktable_5.4.1_=E2=86=92_5.6.0?=
Date: Mon, 22 Jun 2026 19:17:26 +0000
Message-ID: <534268.c4772113490@nixpkgs.nixlore.dev>
In-Reply-To: <534268@nixpkgs.nixlore.dev>
References: <534268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/534268#issuecomment-4772113490
X-GitHub-Login: paperdigits
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should the larger nix user community decide to turn on the AI features, I would no longer be willing to help maintain this package.

We don't need the shell script either, you just need a drive package with open CL support.

On June 22, 2026 7:49:00 AM PDT, Alexthemediocre ***@***.***> wrote:
>Alexthemediocre created an issue (NixOS/nixpkgs#534268)
>
>### Nixpkgs version
>
>- Unstable (26.11)
>
>### Package name
>
>darktable
>
>### Upstream version
>
>5.6.0
>
>### Nixpkgs version
>
>5.4.1
>
>### Changelog
>
>https://github.com/darktable-org/darktable/releases/tag/release-5.6.0
>
>### Additional context
>
>This update introduces an optional AI subsystem, gated behind the `-DUSE_AI=ON` build flag and disabled by default in preferences. Also adds "install scripts for Linux and Windows that set up GPU acceleration for the new AI features" - might need some consideration if it's decided that the package should be built with the AI flag.
>
>### Notify maintainers
>
>
>@flosse @mrVanDalo @paperdigits @freyacodes
>---
>
>**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)
>
>
>### I assert that this issue is relevant for Nixpkgs
>
>- [x] I assert that this package update does not yet exist in an [open pull request](https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+is%3Apr+label%3A%228.has%3A+package+%28update%29%22) or in [Nixpkgs Unstable](https://search.nixos.org/packages?channel=unstable).
>- [x] I assert that this is not a [duplicate of any known issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%229.needs%3A+package+%28update%29%22).
>- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
>- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.
>
>### Is this issue important to you?
>
>Add a :+1: [reaction] to [issues you find important].
>
>[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
>[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc
>
>
>-- 
>Reply to this email directly or view it on GitHub:
>https://github.com/NixOS/nixpkgs/issues/534268
>You are receiving this because you were mentioned.
>
>Message ID: ***@***.***>
