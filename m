From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stalwart: 0.15.5 -> 0.16.0
Date: Wed, 22 Apr 2026 14:12:40 +0000
Message-ID: <512341.c4296934940@nixpkgs.nixlore.dev>
In-Reply-To: <512341@nixpkgs.nixlore.dev>
References: <512341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512341#issuecomment-4296934940
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now, some tests are failing
```

thread 'system::system_tests' (18928) panicked at tests/src/utils/server.rs:111:18:
Missing or invalid store type. Try running `STORE=<store_type> cargo test`: NotPresent


failures:
    automation::automation_tests
    cluster::broadcast::cluster_tests
    cluster::stress::stress_tests
    directory::directory_tests
    smtp::inbound::basic::basic_commands
    smtp::inbound::ehlo::ehlo
    smtp::inbound::limits::limits
    smtp::inbound::mail::mail
    smtp::inbound::milter::milter_session
    smtp::inbound::milter::mta_hook_session
    smtp::inbound::rcpt::rcpt
    smtp::inbound::rewrite::address_rewrite
    smtp::inbound::sign::sign_and_seal
    smtp::inbound::throttle::throttle_inbound
    smtp::lookup::expressions::expressions
    smtp::lookup::utils::strategies
    smtp::management::report::manage_reports
    smtp::outbound::dane::dane_test
    smtp::outbound::dane::dane_verify
    smtp::outbound::fallback_relay::fallback_relay
    smtp::outbound::ip_lookup::ip_lookup_strategy
    smtp::outbound::mta_sts::mta_sts_verify
    smtp::outbound::throttle::throttle_outbound
    smtp::outbound::tls::starttls_optional
    smtp::queue::dsn::generate_dsn
    smtp::queue::manager::queue_due
    smtp::reporting::dmarc::report_dmarc
    smtp::reporting::scheduler::report_scheduler
    smtp::reporting::tls::report_tls
    system::system_tests
    telemetry::telemetry_tests

test result: FAILED. 7 passed; 31 failed; 3 ignored; 0 measured; 21 filtered out; finished in 0.01s
```
