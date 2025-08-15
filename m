From: "dennisoderwald" <dennisoderwald@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: CheckCle Server Monitoring Agent
Date: Fri, 15 Aug 2025 13:32:59 +0000
Message-ID: <433984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/433984
X-GitHub-Login: dennisoderwald
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the package

CheckCle is an Open Source solution for seamless, real-time monitoring of full-stack systems, applications, and infrastructure. It provides developers, sysadmins, and DevOps teams with deep insights and actionable data across every layer of their environment—whether it's servers, applications, or services. With CheckCle, you gain visibility, control, and the ability to ensure optimal performance throughout your entire technology stack.

However, I am primarily interested in a CheckCle Server Monitoring Agent Package. Of course, you could also install CheckCle as a server via NixOS, but I am primarily interested in the agent at the moment.

https://github.com/user-attachments/assets/49991a99-6803-43cc-a780-22b8c7a4f36b

Example installation on Ubuntu/Debian:
```
curl -L -o server-agent.sh "https://cdn.checkcle.io/scripts/server-agent.sh"
chmod +x server-agent.sh
SERVER_TOKEN="srv_y1tn7aql3iq8ru6hzwrg4q" POCKETBASE_URL="https://demo.checkcle.io" SERVER_NAME="" AGENT_ID="agent_w73x4tx2vcrapbir12p2" sudo bash server-agent.sh
```
(Credentials are not critical, it is only the example server)

### Upstream homepage

https://github.com/operacle/checkcle

### Source URL

https://github.com/operacle/checkcle

### License

MIT License

### Platforms

x86_64-linux, aarch64-linux

### Additional context

_No response_

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this package does not yet exist in an [open pull request](https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+is%3Apr+label%3A%228.has%3A+package+%28new%29%22) or in [Nixpkgs Unstable](https://search.nixos.org/packages?channel=unstable).
- [x] I assert that this is not a [duplicate of any known issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+label%3A%220.kind%3A+packaging+request%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### For this package's maintainers:

Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/433984
