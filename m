From: "PukPukov" <PukPukov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: amnezia-vpn: internal error 101
Date: Sat, 29 Nov 2025 20:43:14 +0000
Message-ID: <466367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/466367
X-GitHub-Login: PukPukov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Beta (25.11)

### Describe the bug

Immediately throws internal error 101 after pressing "connect" button (not only with amnezia-wg protocol, also on xray). Does not happen on 25.05, only on 25.11 and unstable.

### Steps to reproduce

Install amnezia vpn, try to connect.

### Expected behaviour

Successfull connection

### Screenshots

_No response_

### Relevant log output

```console
On every connection attempt:

VpnConfigurator::getDnsForConfig "1.1.1.1" "1.0.0.1"
"ConnectToVpn, Server index is 0, container is amnezia-awg, route mode is" Settings::VpnAllExceptSites
IpcClient replica is not connected!
IpcClient::init succeed
Error occurred when init IPC client
qt.remoteobjects:  Signature mismatch for IpcInterfaceReplica "IpcInterface"
```

### Additional context

I am using flakes, system is on 25.05, but amnezia vpn is from 25.11. I cant test if it will work if whole system would be on 25.11 because 25.11 build fails.

Old amnezia vpn versions (the 25.05 version) stopped working after updates to censorship systems in Russia. This issue is critical for russian users of nixos, since nixos.org (and all its subdomains except cache.nixos.org), searchix and hm search (probably?), discord are all banned in Russia and it makes using nixos almost impossible without VPN (you cant look up the wiki, you cant use package search, you cant even ask in discord for help). I cant even notify maintainers because I cant access nixos search to look them up.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.59, NixOS, 25.05 (Warbler), 25.05.20251128.9a7b80b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - channels(root): `"nixos-25.05"`
 - nixpkgs: `/nix/store/3b3zkj8cxpakmh6k4papb0hl3pq2pj4y-source`

### Notify maintainers

_No response_

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/466367
