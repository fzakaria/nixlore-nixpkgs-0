From: "khazaddum" <khazaddum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fetchCrate: Receiving `403 Forbidden` when downloading crate
Date: Tue, 02 Jun 2026 15:14:04 +0000
Message-ID: <527178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/527178
X-GitHub-Login: khazaddum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

When attempting to update an existing working flake, the download of the Rust crate from crates.io fails.

This is even after the changes in PR #525067, it may be [a block on `curl` user agents by crates.io](https://github.com/rust-lang/crates.io/issues/13783)

### Steps to reproduce

Use `pkgs.fetchCrate`.

### Expected behaviour

The download of the crate should succeed.

### Screenshots

_No response_

### Relevant log output

```console
structuredAttrs is enabled                                                                                          
                                                                                                                    
trying https://static.crates.io/crates/zebrad/4.5.3/download                                                        
  % Total    % Received % Xferd  Average Speed  Time    Time    Time   Current                                      
                                 Dload  Upload  Total   Spent   Left   Speed                                        
^M  0      0   0      0   0      0      0      0                              0                                     
curl: (22) The requested URL returned error: 403                                                                    
Warning: Problem (retrying all errors). Retrying in 1 second. 3 retries left.                                       
^M  0      0   0      0   0      0      0      0                              0                                     
curl: (22) The requested URL returned error: 403                                                                    
Warning: Problem (retrying all errors). Retrying in 2 seconds. 2 retries left.                                      
^M  0      0   0      0   0      0      0      0                              0                                     
curl: (22) The requested URL returned error: 403                                                                    
Warning: Problem (retrying all errors). Retrying in 4 seconds. 1 retry left.                                        
^M  0      0   0      0   0      0      0      0                              0                                     
curl: (22) The requested URL returned error: 403                                                                    
error: cannot download zebrad-4.5.3.tar.gz from any mirror
```

### Additional context

_No response_

### System metadata

N/A

### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/527178
