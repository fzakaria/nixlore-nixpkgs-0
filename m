From: "skyethepinkcat" <skyethepinkcat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: kpcli: Missing Perl Dependencies
Date: Thu, 17 Sep 2026 16:25:45 +0000
Message-ID: <564279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/564279
X-GitHub-Login: skyethepinkcat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

When running kpcli on a kdbx file a number of perl dependencies are missing.

### Steps to reproduce

Run ``kpcli /path/to/password.kdbx`` on a kdbx file. After inputting the password, you will get an error about perl dependencies. See the logs for an example.

### Expected behaviour

The file should open in kpcli as intended.

### Screenshots

_No response_

### Relevant log output

```console
Can't locate Iterator/Simple.pm in @INC (you may need to install the Iterator::Simple module) (@INC entries checked: /nix/store/q7c422n6hrikrjmwinp4500l219422dl-perl5.42.3-B-Hooks-EndOfScope-0.26/lib/perl5/site_perl/5.42.3/x86_64-linux-thread-multi /nix/store/q7c422n6hrikrjmwinp4500l219422dl-perl5.42.3-B-Hooks-EndOfScope-0.26/lib/perl5/site_perl/5.42.3 /nix/store/q7c422n6hrikrjmwinp4500l219422dl-perl5.42.3-B-Hooks-EndOfScope-0.26/lib/perl5/site_perl /nix/store/jbsi484cyh9bw3lnmwl7p5jjc5k3zxb6-perl5.42.3-Capture-Tiny-0.48/lib/perl5/site_perl/5.42.3/x86_64-linux-thread-multi /nix/store/jbsi484cyh9bw3lnmwl7p5jjc5k3zxb6-perl5.42.3-Capture-Tiny-0.48/lib/perl5/site_perl/5.42.3 /nix/store/jbsi484cyh9bw3lnmwl7p5jjc5k3zxb6-perl5.42.3-Capture-Tiny-0.48/lib/perl5/site_perl /nix/store/6xhb4dmw73kkp8jlzhcgmn60z4926b3s-perl5.42.3-Clipboard-0.28/lib/perl5/site_perl/5.42.3/x86_64-linux-thread-multi /nix/store/6xhb4dmw73kkp8jlzhcgmn60z4926b3s-perl5.42.3-Clipboard-0.28/lib/perl5/site_perl/5.42.3 /nix/store/6xhb4dmw73kkp8jlzhcgmn60z4926b3s-perl5.42.3-Clipboard-0.28/lib/perl5/site_perl /nix/store/lnswvzq5nwhrmasi7fwjq4s1d9vnigvf-perl5.42.3-Clone-0.46/lib/perl5/site_perl/5.42.3/x86_64-linux-thread-multi /nix/store/lnswvzq5nwhrmasi7fwjq4s1d9vnigvf-perl5.42.3-Clone-0.46/lib/perl5/site_perl/5.42.3 /nix/store/lnswvzq5nwhrmasi7fwjq4s1d9vnigvf-perl5.42.3-Clone-0.46/lib/perl5/site_perl /nix/store/z8dh99p9hcz506djp3a2hjqhivdl23vf-perl5.42.3-Crypt-Rijndael-1.16/lib/perl5/site_perl/5.42.3/x86_64-linux-thread-multi /nix/store/z8dh99p9hcz506djp3a2hjqhivdl23vf-perl5.42.3-Crypt-Rijndael-1.16/lib/perl5/site_perl/5.42.3 /nix/store/z8dh99p9hcz506djp3a2hjqhivdl23vf-perl5.42.3-Crypt-Rijndael-1.16/lib/perl5/site_perl /nix/store/z7ysx63vyklvcrrkfqsi79ginrcx0i4c-perl5.42.3-CryptX-0.089/lib/perl5/site_perl/5.42.3/x86_64-linux-thread-multi /nix/store/z7ysx63vyklvcrrkfqsi79ginrcx0i4c-perl5.42.3-CryptX-0.089/lib/perl5/site_perl/5.42.3 /nix/store/z7ysx63vyklvcrrkfqsi79ginrcx0i4c-perl5.42.3-CryptX-0.089/lib/perl5/site_perl /nix/store/68wqaiya58rbmpd9pmzlr81jkcb39zfq-perl5.42.3-Devel-GlobalDestruction-0.14/lib/perl5/site_perl/5.42.3/x86_64-linux-thread-multi /nix/store/68wqaiya58rbmpd9pmzlr81jkcb39zfq-perl5.42.3-Devel-GlobalDestruction-0.14/lib/perl5/site_perl/5.42.3 /nix/store/68wqaiya58rbmpd9pmzlr81jkcb39zfq-perl5.42.3-Devel-GlobalDestruction-0.14/lib/perl5/site_perl /nix/store/6snlmb636s87i2spximcr94ry35iz8vy-perl5.42.3-Module-Implementation-0.09/lib/perl5/site_perl/5.42.3/x86_64-linux-thread-multi /nix/store/6snlmb636s87i2spximcr94ry35iz8vy-perl5.42.3-Module-Implementation-0.09/lib/perl5/site_perl/5.42.3 /nix/store/6snlmb636s87i2spximcr94ry35iz8vy-perl5.42.3-Module-Implementation-0.09/lib/perl5/site_perl /nix/store/5q2xf36hpmjxj2nalpwsg6gww8mhf7ij-perl5.42.3-Module-Runtime-0.016/lib/perl5/site_perl/5.42.3/x86_64-linux-thread-multi /nix/store/5q2xf36hpmjxj2nalpwsg6gww8mhf7ij-perl5.42.3-Module-Runtime-0.016/lib/perl5/site_perl/5.42.3 /nix/store/5q2xf36hpmjxj2nalpwsg6gww8mhf7ij-perl5.42.3-Module-Runtime-0.016/lib/perl5/site_perl /nix/store/5yin0qwg8zb52pq7wzb8cjs4xscl7mkp-perl5.42.3-Sort-Naturally-1.03/lib/perl5/site_perl/5.42.3/x86_64-linux-thread-multi /nix/store/5yin0qwg8zb52pq7wzb8cjs4xscl7mkp-perl5.42.3-Sort-Naturally-1.03/lib/perl5/site_perl/5.42.3 /nix/store/5yin0qwg8zb52pq7wzb8cjs4xscl7mkp-perl5.42.3-Sort-Naturally-1.03/lib/perl5/site_perl /nix/store/6h6g5g15bf2jwzjdl5vk1kzrdi5xaz8q-perl5.42.3-Sub-Exporter-Progressive-0.001013/lib/perl5/site_perl/5.42.3/x86_64-linux-thread-multi /nix/store/6h6g5g15bf2jwzjdl5vk1kzrdi5xaz8q-perl5.42.3-Sub-Exporter-Progressive-0.001013/lib/perl5/site_perl/5.42.3 /nix/store/6h6g5g15bf2jwzjdl5vk1kzrdi5xaz8q-perl5.42.3-Sub-Exporter-Progressive-0.001013/lib/perl5/site_perl /nix/store/zcb97zxqfxw3s1gg36aa7iz8mnwcrvah-perl5.42.3-TermReadKey-2.38/lib/perl5/site_perl/5.42.3/x86_64-linux-thread-multi /nix/store/zcb97zxqfxw3s1gg36aa7iz8mnwcrvah-perl5.42.3-TermReadKey-2.38/lib/perl5/site_perl/5.42.3 /nix/store/zcb97zxqfxw3s1gg36aa7iz8mnwcrvah-perl5.42.3-TermReadKey-2.38/lib/perl5/site_perl /nix/store/zdk2z11x0w8znf89ibdmys521irzhrp4-perl5.42.3-Term-ShellUI-0.92/lib/perl5/site_perl/5.42.3/x86_64-linux-thread-multi /nix/store/zdk2z11x0w8znf89ibdmys521irzhrp4-perl5.42.3-Term-ShellUI-0.92/lib/perl5/site_perl/5.42.3 /nix/store/zdk2z11x0w8znf89ibdmys521irzhrp4-perl5.42.3-Term-ShellUI-0.92/lib/perl5/site_perl /nix/store/gnl6xb8l2nxf477ahnkjk2d7j643mkc3-perl5.42.3-Try-Tiny-0.31/lib/perl5/site_perl/5.42.3/x86_64-linux-thread-multi /nix/store/gnl6xb8l2nxf477ahnkjk2d7j643mkc3-perl5.42.3-Try-Tiny-0.31/lib/perl5/site_perl/5.42.3 /nix/store/gnl6xb8l2nxf477ahnkjk2d7j643mkc3-perl5.42.3-Try-Tiny-0.31/lib/perl5/site_perl /nix/store/nn8bjdqkmjqzc2aav151b151hxajf8kz-perl5.42.3-File-KDBX-0.906/lib/perl5/site_perl/5.42.3/x86_64-linux-thread-multi /nix/store/nn8bjdqkmjqzc2aav151b151hxajf8kz-perl5.42.3-File-KDBX-0.906/lib/perl5/site_perl/5.42.3 /nix/store/nn8bjdqkmjqzc2aav151b151hxajf8kz-perl5.42.3-File-KDBX-0.906/lib/perl5/site_perl /nix/store/k8jqp5rv20rfszh3nhdkra85v6bcz6wa-perl5.42.3-File-KeePass-2.03/lib/perl5/site_perl/5.42.3/x86_64-linux-thread-multi /nix/store/k8jqp5rv20rfszh3nhdkra85v6bcz6wa-perl5.42.3-File-KeePass-2.03/lib/perl5/site_perl/5.42.3 /nix/store/k8jqp5rv20rfszh3nhdkra85v6bcz6wa-perl5.42.3-File-KeePass-2.03/lib/perl5/site_perl /nix/store/9blajrf4l7jvpwn2dvbr89mqiv01hwam-perl5.42.3-Package-Stash-0.40/lib/perl5/site_perl/5.42.3/x86_64-linux-thread-multi /nix/store/9blajrf4l7jvpwn2dvbr89mqiv01hwam-perl5.42.3-Package-Stash-0.40/lib/perl5/site_perl/5.42.3 /nix/store/9blajrf4l7jvpwn2dvbr89mqiv01hwam-perl5.42.3-Package-Stash-0.40/lib/perl5/site_perl /nix/store/xzjl72wc39y6c58p9q0j0l1294gskx2n-perl5.42.3-Ref-Util-0.204/lib/perl5/site_perl/5.42.3/x86_64-linux-thread-multi /nix/store/xzjl72wc39y6c58p9q0j0l1294gskx2n-perl5.42.3-Ref-Util-0.204/lib/perl5/site_perl/5.42.3 /nix/store/xzjl72wc39y6c58p9q0j0l1294gskx2n-perl5.42.3-Ref-Util-0.204/lib/perl5/site_perl /nix/store/fnw7y8sgs9ixq1drkzrv56l3nyskz32y-perl5.42.3-Term-ReadLine-Gnu-1.47/lib/perl5/site_perl/5.42.3/x86_64-linux-thread-multi /nix/store/fnw7y8sgs9ixq1drkzrv56l3nyskz32y-perl5.42.3-Term-ReadLine-Gnu-1.47/lib/perl5/site_perl/5.42.3 /nix/store/fnw7y8sgs9ixq1drkzrv56l3nyskz32y-perl5.42.3-Term-ReadLine-Gnu-1.47/lib/perl5/site_perl /nix/store/ynjrrcl79wd07biv1qwbsz96vs7pddjr-perl5.42.3-XML-Parser-2.46/lib/perl5/site_perl/5.42.3/x86_64-linux-thread-multi /nix/store/ynjrrcl79wd07biv1qwbsz96vs7pddjr-perl5.42.3-XML-Parser-2.46/lib/perl5/site_perl/5.42.3 /nix/store/ynjrrcl79wd07biv1qwbsz96vs7pddjr-perl5.42.3-XML-Parser-2.46/lib/perl5/site_perl /nix/store/m4l0j4jmfji30smcsbcbp5kwdm7794zy-perl5.42.3-boolean-0.46/lib/perl5/site_perl/5.42.3/x86_64-linux-thread-multi /nix/store/m4l0j4jmfji30smcsbcbp5kwdm7794zy-perl5.42.3-boolean-0.46/lib/perl5/site_perl/5.42.3 /nix/store/m4l0j4jmfji30smcsbcbp5kwdm7794zy-perl5.42.3-boolean-0.46/lib/perl5/site_perl /nix/store/wcz193fhy49dflk06fzcs5xz36ydqzgn-perl5.42.3-namespace-clean-0.27/lib/perl5/site_perl/5.42.3/x86_64-linux-thread-multi /nix/store/wcz193fhy49dflk06fzcs5xz36ydqzgn-perl5.42.3-namespace-clean-0.27/lib/perl5/site_perl/5.42.3 /nix/store/wcz193fhy49dflk06fzcs5xz36ydqzgn-perl5.42.3-namespace-clean-0.27/lib/perl5/site_perl /nix/store/kfqbfq23lafkrbhxxblzf65baqz5p1ia-perl-5.42.3/lib/perl5/site_perl/5.42.3/x86_64-linux-thread-multi /nix/store/kfqbfq23lafkrbhxxblzf65baqz5p1ia-perl-5.42.3/lib/perl5/site_perl/5.42.3 /nix/store/kfqbfq23lafkrbhxxblzf65baqz5p1ia-perl-5.42.3/lib/perl5/5.42.3/x86_64-linux-thread-multi /nix/store/kfqbfq23lafkrbhxxblzf65baqz5p1ia-perl-5.42.3/lib/perl5/5.42.3) at /nix/store/nn8bjdqkmjqzc2aav151b151hxajf8kz-perl5.42.3-File-KDBX-0.906/lib/perl5/site_perl/5.42.3/File/KDBX/Iterator.pm line 9.
```

### Additional context

I tested this on both linux and darwin, and got the same errors. The missing perlPackages are:

```
CryptArgon2
IteratorSimple
ScopeGuard
XMLLibXML
XMLParser
XMLSAXBase
```

So, a workaround is to use:

```nix
(kpcli.overrideAttrs (
  prev: final: {
    installPhase = ''
      mkdir -p $out/{bin,share}
      cp ${final.src} $out/share/kpcli.pl
      chmod +x $out/share/kpcli.pl

      makeWrapper $out/share/kpcli.pl $out/bin/kpcli --set PERL5LIB \
        "${
          with perlPackages;
          makePerlPath (
            [
              BHooksEndOfScope
              CaptureTiny
              Clipboard
              Clone
              CryptRijndael
              CryptX
              DevelGlobalDestruction
              ModuleImplementation
              ModuleRuntime
              SortNaturally
              SubExporterProgressive
              TermReadKey
              TermShellUI
              TryTiny
              FileKDBX
              FileKeePass
              PackageStash
              RefUtil
              TermReadLineGnu
              boolean
              namespaceclean
              CryptArgon2
              IteratorSimple
              ScopeGuard
              XMLLibXML
              XMLParser
              XMLSAXBase
            ]
            ++ lib.optional stdenv.hostPlatform.isDarwin MacPasteboard
          )
        }"
    '';

  }
))
```

I can make a merge request if desired, wanted to give the maintainer a chance to do so.

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 25.6.0, macOS 26.7`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Lix, like Nix) 2.95.2
System type: aarch64-darwin
Additional system types: x86_64-darwin
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /Users/ii69854/.config/nix/nix.conf:/Users/ii69854/.nix-profile/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/mvf81ya4prc6b98nfmk3aplab60hdcx5-lix-2.95.2/share`
 - channels(root): `""`
 - nixpkgs: `/nix/store/1yzhg5bm6l6556sr1vrk61d5bf2f8a01-source`


### Notify maintainers


@j-keck 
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
GitHub: https://github.com/NixOS/nixpkgs/issues/564279
