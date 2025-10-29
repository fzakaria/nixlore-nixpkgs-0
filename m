From: "h0nIg" <h0nIg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ruby: openssl 3.6 incompatibility
Date: Wed, 29 Oct 2025 15:39:23 +0000
Message-ID: <456753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/456753
X-GitHub-Login: h0nIg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

reported upstream: https://github.com/ruby/openssl/issues/949

possible fix: https://github.com/ruby/openssl/commit/e8481cd687840f6d8247ca70967c1de47093ecb8

### Steps to reproduce

use 3.3.9 default ruby
see https://github.com/ruby/openssl/issues/949

### Expected behaviour

n/a

### Screenshots

_No response_

### Relevant log output

```console
/nix/store/038dbh5abgmhqbwyppazhls5pwdpfqia-ruby-3.3.9/lib/ruby/3.3.0/net/protocol.rb:46:in `connect_nonblock': SSL_connect returned=1 errno=0 peeraddr=xxxxxx:443 state=error: certificate verify failed (unable to get certificate CRL) (OpenSSL::SSL::SSLError)
	from /nix/store/038dbh5abgmhqbwyppazhls5pwdpfqia-ruby-3.3.9/lib/ruby/3.3.0/net/protocol.rb:46:in `ssl_socket_connect'
	from /nix/store/bsxl5i86bw2gl4zsqlk7drrxhk5xkac0-ruby3.3-net-http-0.6.0/lib/ruby/gems/3.3.0/gems/net-http-0.6.0/lib/net/http.rb:1742:in `connect'
	from /nix/store/bsxl5i86bw2gl4zsqlk7drrxhk5xkac0-ruby3.3-net-http-0.6.0/lib/ruby/gems/3.3.0/gems/net-http-0.6.0/lib/net/http.rb:1642:in `do_start'
	from /nix/store/bsxl5i86bw2gl4zsqlk7drrxhk5xkac0-ruby3.3-net-http-0.6.0/lib/ruby/gems/3.3.0/gems/net-http-0.6.0/lib/net/http.rb:1631:in `start'
```

### Additional context

_No response_

### System metadata

x86_64-linux

### Notify maintainers

@manveru 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/456753
