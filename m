From: "jbgcarnes" <jbgcarnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: lycheeslicer: desktop item does not include all needed mime types
Date: Fri, 11 Sep 2026 17:49:56 +0000
Message-ID: <562353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/562353
X-GitHub-Login: jbgcarnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

The currently packaged Lychee Slicer program installs a `.desktop` file for Lychee, which is fantastic. However, to handle Lychee's authentication mechanism, you need to include an additional mimeType to the `.desktop` file. The type, from upstream is: `x-scheme-handler/lycheeslicer`

You can see this in upstreams suggestions and issues with appimage authentication on Linux here: https://support.mango3d.io/support/solutions/articles/79000150231-linux-appimage-authentication-issue

### Steps to reproduce

- Install lycheeslicer onto the system (environment.systemPackages will do)
- Launch lycheeslicer 
- When prompted, attempt to follow the login flow
- After you login to Lychee online, it's supposed to use xdg portal to send the authentication token to your system, but will not complete

### Expected behaviour

That you can login to lycheeslicer using the required authentication mechanism from the application. The desktop file should associate the appropriate mime type to the program.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

I'll edit this later and input when I get home

### Notify maintainers


@Tarinaky 
@ZachDavies 
---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/562353
